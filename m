From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dia crashes immediately after start-up
Date: Thu, 06 Feb 2014 19:12:51 +0000
Message-ID: <1691.c34358870@nixpkgs.nixlore.dev>
In-Reply-To: <1691@nixpkgs.nixlore.dev>
References: <1691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1691#issuecomment-34358870
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 6 February 2014 19:49, Peter Simons notifications@github.com wrote:

> Can anyone run dia successfully? When I try it, the tool almost immediately crashes:
> 
> $ dia
> 
> (dia:450): GLib-GObject-WARNING **: attempting to add an interface (DiaInteractiveRendererInterface) to class (DiaGdkRenderer) after class_init
> 
> *\* (dia:450): CRITICAL **: dia_renderer_set_size: assertion 'irenderer != NULL' failed
> 
> *\* (dia:450): CRITICAL **: dia_renderer_set_size: assertion 'irenderer != NULL' failed
> Segmentation fault

Same here.

Seems to be happening elsewhere too:
https://bugs.launchpad.net/ubuntu/+source/dia/+bug/1102960
