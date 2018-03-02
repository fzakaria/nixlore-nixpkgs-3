From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsbep: init at 0.1.0
Date: Fri, 02 Mar 2018 12:06:48 +0000
Message-ID: <36182.c369904325@nixpkgs.nixlore.dev>
In-Reply-To: <36182@nixpkgs.nixlore.dev>
References: <36182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36182#issuecomment-369904325
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What does this script? If it not useful it can be removed. Otherwise it can be conditionally removed with `lib.optional` on the platforms it breaks.
