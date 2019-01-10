From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: platformio needs some cleanup
Date: Thu, 10 Jan 2019 22:41:16 +0000
Message-ID: <38571.c453283507@nixpkgs.nixlore.dev>
In-Reply-To: <38571@nixpkgs.nixlore.dev>
References: <38571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38571#issuecomment-453283507
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll probably end up doing this myself because I need platformio for https://esphomelib.com/esphomeyaml/. (See https://github.com/OttoWinter/esphomeyaml/blob/13eca6012d743ca559583af0c85607b0318572af/setup.py#L26.)
I'll have to look into how I can turn platformio into a python module because it uses `buildFHSUserEnv`. If someone has any experience with this, feel free to tell me.
