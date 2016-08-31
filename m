From: "rqcy" <rqcy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Python libraries in neuron package
Date: Wed, 31 Aug 2016 11:20:02 +0000
Message-ID: <17914.c243734373@nixpkgs.nixlore.dev>
In-Reply-To: <17914@nixpkgs.nixlore.dev>
References: <17914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17914#issuecomment-243734373
X-GitHub-Login: rqcy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> when you mean you want to use Python with Neuron, is then the base
> interpreter enough or do you also want to use additional modules?

Hi,

I'm not sure what do you mean by “base interpreter” and “additional
modules”.

I usually start Python or IPython, and import required modules, e.g.:

   import neuron
   from neuron import h

   import numpy as np
   import pandas as pd

etc.

Stefan
