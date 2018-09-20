From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildImage: support impure dates
Date: Thu, 20 Sep 2018 19:25:33 +0000
Message-ID: <47005.c423303248@nixpkgs.nixlore.dev>
In-Reply-To: <47005@nixpkgs.nixlore.dev>
References: <47005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47005#issuecomment-423303248
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra do you think it is bad to have the ability to break binary reproducibility?  This change keeps the reproducibility by default, and but does allow users to make a trade-off.
