From: "hello-smile6" <hello-smile6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] goreleaser: fix reproducibility
Date: Thu, 10 Dec 2026 23:45:48 +0000
Message-ID: <600256.c7604375685@nixpkgs.nixlore.dev>
In-Reply-To: <600256@nixpkgs.nixlore.dev>
References: <600256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600256#issuecomment-7604375685
X-GitHub-Login: hello-smile6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210234548._U-fWw10DCfN-G9z6F9FWVhNdGkDb6ibOj1YY1IhHXQ@z>

Would the approach used by #600270 (using a patch to the mango project that adds `SOURCE_DATE_EPOCH` support rather than directly replacing `time.Now()`) be preferred for this?
