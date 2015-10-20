From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-fhs-userenv: possibly map all UIDs?
Date: Tue, 20 Oct 2015 12:16:06 +0000
Message-ID: <10496.c149546753@nixpkgs.nixlore.dev>
In-Reply-To: <10496@nixpkgs.nixlore.dev>
References: <10496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10496#issuecomment-149546753
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would have thought fakeroot should handle UID 0 for us, but it apparently doesn't work properly in our fhs-userenv.
