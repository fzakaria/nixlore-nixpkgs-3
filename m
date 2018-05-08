From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tensorboard results in error about html5lib when used with python 3.6m
Date: Tue, 08 May 2018 13:01:53 +0000
Message-ID: <39588.c387394433@nixpkgs.nixlore.dev>
In-Reply-To: <39588@nixpkgs.nixlore.dev>
References: <39588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39588#issuecomment-387394433
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is as said -- Tensorboard is not supported on Python 3.6. We hack around it allowing Tensorflow to be installed without Tensorboard in this case.
