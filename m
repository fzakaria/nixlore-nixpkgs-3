From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unstable channel hasn't updated in a week
Date: Sat, 27 Feb 2016 08:36:51 +0000
Message-ID: <13439.c189605788@nixpkgs.nixlore.dev>
In-Reply-To: <13439@nixpkgs.nixlore.dev>
References: <13439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13439#issuecomment-189605788
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hydra.NixOS.org is not official? :(

## 

Sincerely,
Arseniy Seroka

On 27 February 2016 11:35:30 Oliver Charles notifications@github.com wrote:

> But this issue is nothing about Hydra. What happens if you just use the
> official cache?
> 
> On Sat, 27 Feb 2016 12:31 am Arseniy Seroka notifications@github.com
> wrote:
> 
> > Can't perform an upgrade, getting this error:
> > 
> > **\* Downloading 
> > ‘https://hydra.nixos.org/nar/g9lzz73ksnfxahyrv1gb9yqm229lb1mw-nuke-references’ 
> > (signed by ‘hydra.nixos.org-1’) to 
> > ‘/nix/store/g9lzz73ksnfxahyrv1gb9yqm229lb1mw-nuke-references’...
> >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
> >                                  Dload  Upload   Total   Spent    Left  Speed
> >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
> > curl: (22) The requested URL returned error: 404 Not Found
> > 
> > bzip2: Compressed file ends unexpectedly;
> >     perhaps it is corrupted?  _Possible_ reason follows.
> > bzip2: Inappropriate ioctl for device
> >     Input file = (stdin), output file = (stdout)
> > 
> > It is possible that the compressed file(s) have become corrupted.
> > You can use the -tvv option to test integrity of such files.
> > 
> > You can use the `bzip2recover' program to attempt to recover
> > data from undamaged sections of corrupted files.
> > 
> > error: unexpected end-of-file
> > download of 
> > ‘https://hydra.nixos.org/nar/g9lzz73ksnfxahyrv1gb9yqm229lb1mw-nuke-references’ 
> > failed: No such file or directory
> > could not download 
> > ‘/nix/store/g9lzz73ksnfxahyrv1gb9yqm229lb1mw-nuke-references’ from any 
> > binary cache
> > fetching path ‘/nix/store/g9lzz73ksnfxahyrv1gb9yqm229lb1mw-nuke-references’ 
> > failed with exit code 1
> > error: some substitutes for the outputs of derivation 
> > ‘/nix/store/xhv50yf7rrdsq59sn2pjafyklfh6v4qv-nuke-references.drv’ failed 
> > (usually happens due to networking issues); try ‘--fallback’ to build 
> > derivation from source
> > 
> > --fallback doesn't help.
> > 
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/issues/13439#issuecomment-189538168.
> 
> ---
> 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/issues/13439#issuecomment-189605569
