From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tensorflow crashes on GPU
Date: Sun, 01 Sep 2019 20:42:10 +0000
Message-ID: <67257.c526951365@nixpkgs.nixlore.dev>
In-Reply-To: <67257@nixpkgs.nixlore.dev>
References: <67257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67257#issuecomment-526951365
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, thanks.

Again FWIW the same problem occurs with pytorch. It seems that some incompatible version of a library is found when using the LD_PRELOAD trick to point to the cuda library which comes with the host OS. Unfortunately the problem manifests itself with a very poor error message ("unknown error") so I am not sure what to do.
