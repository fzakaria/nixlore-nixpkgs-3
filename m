From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add system.unsafeOverrides to quick replace system dependencies
Date: Mon, 09 Jun 2014 12:24:55 +0000
Message-ID: <2837.c45485465@nixpkgs.nixlore.dev>
In-Reply-To: <2837@nixpkgs.nixlore.dev>
References: <2837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2837#issuecomment-45485465
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What happens if the replacement derivation has a different name length? Should the module verify that name length is correct before continuing?
