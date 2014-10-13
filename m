From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] New package: lxqt 0.7
Date: Mon, 13 Oct 2014 18:41:36 +0000
Message-ID: <4347.c58935988@nixpkgs.nixlore.dev>
In-Reply-To: <4347@nixpkgs.nixlore.dev>
References: <4347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4347#issuecomment-58935988
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ellis: Having dependencies between patches isn't a bad thing. Just order the qt patch before the lxqt patch.

Is the qt patch a fix for our qt in general or workaround needed only for lxqt? IOW, is it something that should be applied anyways, whether or not lxqt gets merged? If it falls into the first category it should definitely be a separate commit (separate logical changes).
