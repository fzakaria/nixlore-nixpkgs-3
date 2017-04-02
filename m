From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lighttpd: add Nextcloud sub-service
Date: Sun, 02 Apr 2017 10:44:45 +0000
Message-ID: <19703.c290978372@nixpkgs.nixlore.dev>
In-Reply-To: <19703@nixpkgs.nixlore.dev>
References: <19703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19703#issuecomment-290978372
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the example. I'll give it another try when master branch is usable again.

Did you manually edit config.php after deployment? I'm guessing "yes", so did you try putting the generated parts of the configuration in a separate file and then add it to config.php via the include directive? I'm guessing it's easier to inject a single line (include directive) than manipulating php arrays in-place.
