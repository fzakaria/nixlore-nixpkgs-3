From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rngd: update modalias to match cpu type
Date: Sat, 17 Sep 2016 10:55:15 +0000
Message-ID: <18680.c247762862@nixpkgs.nixlore.dev>
In-Reply-To: <18680@nixpkgs.nixlore.dev>
References: <18680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18680#issuecomment-247762862
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I got the bindsTo logic wrong, /dev/random won't cause the job to start it's just required for it. Those udev rules should though.
