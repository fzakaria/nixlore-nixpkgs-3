From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The state of Emacs
Date: Tue, 12 Apr 2016 13:21:03 +0000
Message-ID: <11503.c208901565@nixpkgs.nixlore.dev>
In-Reply-To: <11503@nixpkgs.nixlore.dev>
References: <11503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11503#issuecomment-208901565
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, this looks good, but how do I use package versions from melpa in preference to the elpa version? I have the following setup:

```
bigEmacs = with pkgs.emacs24PackagesNg; emacsWithPackages [
  company
  company-ghc
  # ... and a whole lot more
]

environment.systemPackages = [
  bigEmacs
];
```

Also do you need any help writing documentation?
