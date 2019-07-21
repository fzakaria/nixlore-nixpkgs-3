From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: referencing /dev/disk/by-partuuid/... in postBootCommands hangs after systemd updated from 220 to 225
Date: Sun, 21 Jul 2019 21:15:24 +0000
Message-ID: <16460.c513588173@nixpkgs.nixlore.dev>
In-Reply-To: <16460@nixpkgs.nixlore.dev>
References: <16460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16460#issuecomment-513588173
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this is still an issue on 19.03. Basically the same symptom as in my initial message here, except I think the last boot message is `setting up /etc...`.
