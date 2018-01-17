From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm-5: add extra 'python' output for opt-viewer tool
Date: Wed, 17 Jan 2018 17:28:40 +0000
Message-ID: <33871.c358379620@nixpkgs.nixlore.dev>
In-Reply-To: <33871@nixpkgs.nixlore.dev>
References: <33871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33871#issuecomment-358379620
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could alternatively delete it, but saving it to an extra output seems a bit kinder :).

Eventually we can try wrapping it or something to get it working, but mostly want to fix Darwin closure with LLVM 5.
