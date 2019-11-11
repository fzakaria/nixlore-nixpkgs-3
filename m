From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sublime3: open new link does not work
Date: Mon, 11 Nov 2019 10:22:54 +0000
Message-ID: <73077.c552382944@nixpkgs.nixlore.dev>
In-Reply-To: <73077@nixpkgs.nixlore.dev>
References: <73077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73077#issuecomment-552382944
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
kf5.kservice.sycoca: ERROR writing database "/home/andrey/.cache/ksycoca5_en_4v8+t83XVDI1ahgMTvpVh_Z_UiM=" . Disk full?
```
Double-checking that your disk is indeed not full. Then the next thing would be to check if you have write permissions on that file, is it owned by your user?
