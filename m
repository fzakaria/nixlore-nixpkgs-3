From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] fetchFromGitHub for release archives
Date: Tue, 23 Oct 2018 17:21:12 +0000
Message-ID: <16513.c432339940@nixpkgs.nixlore.dev>
In-Reply-To: <16513@nixpkgs.nixlore.dev>
References: <16513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16513#issuecomment-432339940
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we keep this open?
I find using `fetchurl` for stable releases to be clearer and more straightforward. The biggest problem is rather the opposite (some using fetchurl on unstable GH archives)
