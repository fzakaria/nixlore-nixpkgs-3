From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: realpath called with unchecked arguments nullifies Docker image building support on NixOS
Date: Wed, 14 Dec 2016 03:23:37 +0000
Message-ID: <21100.c266932328@nixpkgs.nixlore.dev>
In-Reply-To: <21100@nixpkgs.nixlore.dev>
References: <21100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21100#issuecomment-266932328
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have my hands all over the git blame due to a readability and documentation refactor I did a while back but unfortunately the actual logic of the functions was mostly a blind copypaste on my part :( I could take a look at what's going on but my insight wouldn't be any better than anyone else.
