From: "tyrion" <tyrion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add mailspring
Date: Sun, 29 Sep 2019 09:43:11 +0000
Message-ID: <69027.c536275161@nixpkgs.nixlore.dev>
In-Reply-To: <69027@nixpkgs.nixlore.dev>
References: <69027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69027#issuecomment-536275161
X-GitHub-Login: tyrion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hola @rummik, I added you as a collaborator to my fork of nixpkgs. I think you should then be able to make changes to this PR. Feel free to do so!
For example adding gnome-keyring as an explicit dependency would be great. I just didn't figure out how to do it last time.

Anyway, I am wondering if you managed to make mailspring run without using `buildFHSUserEnv`. In that case I think your approach might be a better place to start from.
