From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libffi: 3.2.1 -> 3.3
Date: Mon, 16 Dec 2019 22:08:01 +0000
Message-ID: <74855.c566266501@nixpkgs.nixlore.dev>
In-Reply-To: <74855@nixpkgs.nixlore.dev>
References: <74855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74855#issuecomment-566266501
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right, I must've made some mistake. Another bisect showed that a different commit was responsible. Fix: https://github.com/NixOS/nixpkgs/pull/75801
