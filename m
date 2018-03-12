From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundler: 1.14.6 -> 1.16.1
Date: Mon, 12 Mar 2018 18:54:15 +0000
Message-ID: <36409.c372423943@nixpkgs.nixlore.dev>
In-Reply-To: <36409@nixpkgs.nixlore.dev>
References: <36409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36409#issuecomment-372423943
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverted again `97fff8d8065e79e89972bc644d88787d7d37edf9` because this is known to break gitlab: https://github.com/NixOS/nixpkgs/pull/30881#issuecomment-340825319
