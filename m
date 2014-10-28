From: "jirkamarsik" <jirkamarsik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Added acgtk-1.1 and dependencies ansiterminal-0.6.5 and bolt-1.4
Date: Tue, 28 Oct 2014 14:11:05 +0000
Message-ID: <4697.c60760792@nixpkgs.nixlore.dev>
In-Reply-To: <4697@nixpkgs.nixlore.dev>
References: <4697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4697#issuecomment-60760792
X-GitHub-Login: jirkamarsik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the output from the CI build. These are the relevant lines from https://s3.amazonaws.com/archive.travis-ci.org/jobs/39261313/log.txt.

```
curl: (56) Recv failure: Connection reset by peer
error: cannot download acg-1.1-20140905.tar.gz from any mirror
```

I re-checked the URL and the hash for the download and they seem correct. Is it possible that the build failed due to a network error? How would I trigger a new one?
