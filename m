From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build Tensorflow from source
Date: Mon, 06 Nov 2017 09:44:52 +0000
Message-ID: <30434.c342096354@nixpkgs.nixlore.dev>
In-Reply-To: <30434@nixpkgs.nixlore.dev>
References: <30434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30434#issuecomment-342096354
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan I've seen this article but isn't this a design document? I thought that this functionality is not implemented yet -- if I'm mistaken it's great, let's then just passthru `NIX_*`.

About local repositories -- I didn't know that! From the build file it seemed that it'd always just download dependencies over the network but I'm very unfamiliar with Bazel. It would be great if you could take a look at it.
