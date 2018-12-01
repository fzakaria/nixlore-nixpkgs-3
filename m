From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd-image: Slims the ext4 filesystem even more.
Date: Sat, 01 Dec 2018 00:14:58 +0000
Message-ID: <51207.c443378399@nixpkgs.nixlore.dev>
In-Reply-To: <51207@nixpkgs.nixlore.dev>
References: <51207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51207#issuecomment-443378399
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*Force push was to add 16MB free to the image; zero blocks caused `init` in stage-2 to fail; and many many services to fail starting.*
