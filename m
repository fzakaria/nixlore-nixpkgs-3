From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mattermost module does not create postgres database anymore
Date: Thu, 16 Feb 2017 11:14:28 +0000
Message-ID: <22860.c280303333@nixpkgs.nixlore.dev>
In-Reply-To: <22860@nixpkgs.nixlore.dev>
References: <22860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22860#issuecomment-280303333
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed this by  changing ` PrivateTmp=true` to `PrivateTmp=false`

I'll open a pull request
