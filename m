From: "jamii" <jamii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: In firefox-devedition-bin, no-auto-update policy doesn't appear
Date: Wed, 23 Jan 2019 13:13:11 +0000
Message-ID: <54477.c456796381@nixpkgs.nixlore.dev>
In-Reply-To: <54477@nixpkgs.nixlore.dev>
References: <54477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54477#issuecomment-456796381
X-GitHub-Login: jamii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same update prompt with `firefox-devedition`. 

```
[nix-shell:~]$ ls -n /nix/store/ | grep firefox-devedition-bin-unwrapped 
dr-xr-xr-x   4     0     0       4096 Jan  1  1970 gizv506v78cqi25n7di71c43nlgly01p-firefox-devedition-bin-unwrapped-64.0b5
dr-xr-xr-x   4     0     0       4096 Jan  1  1970 hnclgrymli9nfnqqdig06hc50wi7mf1j-firefox-devedition-bin-unwrapped-64.0b5
-r--r--r--   1     0     0       8726 Jan  1  1970 k2k1yr3wabxgrjd0bjgmrnljgfk57j95-firefox-devedition-bin-unwrapped-64.0b5.drv
-r--r--r--   1     0     0       8744 Jan  1  1970 r7jbg532fh8ycl3wg5ndixq3mbfpcnb7-firefox-devedition-bin-unwrapped-64.0b5.drv

[nix-shell:~]$ ls /nix/store/gizv506v78cqi25n7di71c43nlgly01p-firefox-devedition-bin-unwrapped-64.0b5/lib/firefox-bin-64.0b5/distribution
ls: cannot access '/nix/store/gizv506v78cqi25n7di71c43nlgly01p-firefox-devedition-bin-unwrapped-64.0b5/lib/firefox-bin-64.0b5/distribution': No such file or directory

[nix-shell:~]$ ls /nix/store/hnclgrymli9nfnqqdig06hc50wi7mf1j-firefox-devedition-bin-unwrapped-64.0b5/lib/firefox-bin-64.0b5/distribution
ls: cannot access '/nix/store/hnclgrymli9nfnqqdig06hc50wi7mf1j-firefox-devedition-bin-unwrapped-64.0b5/lib/firefox-bin-64.0b5/distribution': No such file or directory
```
