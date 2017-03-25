From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm crash on unstable
Date: Sat, 25 Mar 2017 18:50:56 +0000
Message-ID: <24172.c289231634@nixpkgs.nixlore.dev>
In-Reply-To: <24172@nixpkgs.nixlore.dev>
References: <24172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24172#issuecomment-289231634
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was there a change that switched gdm back to X (ronnys logs, globins test log)?
When I touched this code gdm was started with wayland and not X.

Debug information might help now (See https://github.com/NixOS/nixpkgs/pull/19742).
