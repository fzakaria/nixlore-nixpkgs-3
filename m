From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tensorboard results in error about html5lib when used with python 3.6m
Date: Fri, 27 Apr 2018 16:52:18 +0000
Message-ID: <39588.c385029560@nixpkgs.nixlore.dev>
In-Reply-To: <39588@nixpkgs.nixlore.dev>
References: <39588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39588#issuecomment-385029560
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tensorboard officially only supports python up to version 3.5, see e.g. https://github.com/tensorflow/tensorboard/issues/427#issuecomment-326715655 (maybe support has been added in the meantime?).
However, once a new version of tensorboard inlcuding https://github.com/tensorflow/tensorboard/pull/1142 is released, this may be fixed. It will also allow us to drop the old versions of html5lib and bleach from pythonPackages.
