From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vips: 8.6.3 -> 8.6.4
Date: Tue, 19 Jun 2018 04:43:45 +0000
Message-ID: <42201.c398272597@nixpkgs.nixlore.dev>
In-Reply-To: <42201@nixpkgs.nixlore.dev>
References: <42201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42201#issuecomment-398272597
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42201&attempt_id=32ba0e02-98bb-4d5a-ad63-f3176d99aa7a)

Attempted: vips

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/h33b98hjz5dhb5rq9ziahi96cmrwf5wl-vips-8.6.4
/nix/store/h33b98hjz5dhb5rq9ziahi96cmrwf5wl-vips-8.6.4/bin/vips-8.6: interpreter directive changed from "/bin/bash" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/bash"
/nix/store/h33b98hjz5dhb5rq9ziahi96cmrwf5wl-vips-8.6.4/bin/vipsprofile: interpreter directive changed from "/usr/bin/python2" to "/nix/store/nk1fsyn21g4pmchac1y9skmxryha7m64-python-2.7.15/bin/python2"
/nix/store/h33b98hjz5dhb5rq9ziahi96cmrwf5wl-vips-8.6.4/bin/batch_crop: interpreter directive changed from "/bin/sh" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/sh"
/nix/store/h33b98hjz5dhb5rq9ziahi96cmrwf5wl-vips-8.6.4/bin/batch_rubber_sheet: interpreter directive changed from "/bin/sh" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/sh"
/nix/store/h33b98hjz5dhb5rq9ziahi96cmrwf5wl-vips-8.6.4/bin/batch_image_convert: interpreter directive changed from "/bin/sh" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/sh"
/nix/store/h33b98hjz5dhb5rq9ziahi96cmrwf5wl-vips-8.6.4/bin/shrink_width: interpreter directive changed from "/bin/sh" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/sh"
/nix/store/h33b98hjz5dhb5rq9ziahi96cmrwf5wl-vips-8.6.4/bin/light_correct: interpreter directive changed from "/bin/sh" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/h33b98hjz5dhb5rq9ziahi96cmrwf5wl-vips-8.6.4...
/nix/store/h33b98hjz5dhb5rq9ziahi96cmrwf5wl-vips-8.6.4
```
