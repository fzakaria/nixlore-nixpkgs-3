From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix buildStackProject in nix-build
Date: Sat, 04 Nov 2017 11:32:43 +0000
Message-ID: <30072.c341889880@nixpkgs.nixlore.dev>
In-Reply-To: <30072@nixpkgs.nixlore.dev>
References: <30072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30072#issuecomment-341889880
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it normal that `stack` need to download build plan every time I call `nix-build`even there is nothing change and the last build was success?
