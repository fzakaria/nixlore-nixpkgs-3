From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lilypond{,-unstable}: fails to find essential fonts
Date: Tue, 22 Dec 2026 14:20:57 +0000
Message-ID: <475517.c7954435966@nixpkgs.nixlore.dev>
In-Reply-To: <475517@nixpkgs.nixlore.dev>
References: <475517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475517#issuecomment-7954435966
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I actually see the other system text fonts with my fix, and I don't see any warning:

```
$ lilypond -dshow-available-fonts
GNU LilyPond 2.26.0 (running Guile 3.0)
family Verdana
 Verdana:style=Regular,Normal,obyčejné,Standard,Κανονικά,Normaali,Normál,Normale,Standaard,Normalny,Обычный,Normálne,Navadno,Arrunta
family .Apple SD Gothic NeoI
 .Apple SD Gothic NeoI,Apple SD 산돌고딕 Neo:style=Medium,중간체
family Al Bayan
 Al Bayan,البيان:style=Plain,平體,Almindelig,Standard,Normaali,Simple,Piano,プレーン,보통체,Normaal,Vanlig,Plano,Прямой,Normal,普通体,بسيط
family Courier
 Courier:style=Bold,粗體,Fed,Fett,Puolilihava,Gras,Grassetto,ボールド,볼드체,Vet,Fet,Negrito,Жирный,粗体,Negrita
```
(and hundreds more, excluded for brevity)
