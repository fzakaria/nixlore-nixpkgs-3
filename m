From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fpp: 0.7.2 -> 0.8.2
Date: Tue, 20 Aug 2019 18:08:07 +0000
Message-ID: <67016.c523131183@nixpkgs.nixlore.dev>
In-Reply-To: <67016@nixpkgs.nixlore.dev>
References: <67016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67016#issuecomment-523131183
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 ./bin/fpp 
Traceback (most recent call last):
  File "/nix/store/580bsdd6b8gp81barj8h5v2l1f5vbr66-fpp-0.8.2/share/fpp/src/processInput.py", line 12, in <module>
    import format
  File "/nix/store/580bsdd6b8gp81barj8h5v2l1f5vbr66-fpp-0.8.2/share/fpp/src/format.py", line 13, in <module>
    from formattedText import FormattedText
  File "/nix/store/580bsdd6b8gp81barj8h5v2l1f5vbr66-fpp-0.8.2/share/fpp/src/formattedText.py", line 9, in <module>
    from colorPrinter import ColorPrinter
  File "/nix/store/580bsdd6b8gp81barj8h5v2l1f5vbr66-fpp-0.8.2/share/fpp/src/colorPrinter.py", line 7, in <module>
    import output
  File "/nix/store/580bsdd6b8gp81barj8h5v2l1f5vbr66-fpp-0.8.2/share/fpp/src/output.py", line 8, in <module>
    from builtins import str
```
