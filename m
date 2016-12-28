From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSUserEnv doesn't work for non-root users in grsecurity
Date: Wed, 28 Dec 2016 20:45:07 +0000
Message-ID: <21327.c269538201@nixpkgs.nixlore.dev>
In-Reply-To: <21327@nixpkgs.nixlore.dev>
References: <21327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21327#issuecomment-269538201
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin Exactly, see #21387 (that's why I closed it). However I left this one open because I don't know if we have any mechanism to change this grsecurity setting (e.g. with a build flag) currently.
