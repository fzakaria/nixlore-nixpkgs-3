From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RescueTime doesn't work due to SSL CA certificates
Date: Tue, 06 Sep 2016 12:27:13 +0000
Message-ID: <18314.c244934472@nixpkgs.nixlore.dev>
In-Reply-To: <18314@nixpkgs.nixlore.dev>
References: <18314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18314#issuecomment-244934472
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, that was a red herring. It seems that RescueTime works if you have `/usr/share/rescuetime/curl-ca-bundle.crt`, but I'm not sure how to best fix this problem.
