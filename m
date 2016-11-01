From: "awjamison" <awjamison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vnstat fails to start on unstable
Date: Tue, 01 Nov 2016 20:58:00 +0000
Message-ID: <20042.c257694600@nixpkgs.nixlore.dev>
In-Reply-To: <20042@nixpkgs.nixlore.dev>
References: <20042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20042#issuecomment-257694600
X-GitHub-Login: awjamison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The daemon wasn't running. Starting it fixed this. 
`$ sudo vnstatd -d`
