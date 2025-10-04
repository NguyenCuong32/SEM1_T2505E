<?php
echo "Demo 02 - PHP Basic";
// Định nghĩa hàm
function add($a,$b){
    return $a + $b;
}
function loop(){
    for($i=0; $i<10;$i++){
        echo "<br> i = $i";
    }
}
function loop_foreach(){
    $variable = array("name"=>"Nguyen Thanh Nam","birthday"=>"10/10/2001");
   foreach ($variable as $key => $value) {
    echo "<br> $key => $value";
   }
}
$result = add(5,10);

echo "<br> Result of add(5,10) = $result";
loop();
loop_foreach();
?>