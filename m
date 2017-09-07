From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for 17.09
Date: Thu, 07 Sep 2017 21:25:39 +0000
Message-ID: <28643.c327931652@nixpkgs.nixlore.dev>
In-Reply-To: <28643@nixpkgs.nixlore.dev>
References: <28643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28643#issuecomment-327931652
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a few hours of bisecting it seems the failure in `vapoursynth` is caused by the gcc 6 update.
Do you know anything about this error?
```
C++ compiler does not understand std::mutex (a C++11 feature)
```
