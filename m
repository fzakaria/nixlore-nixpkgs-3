From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 19.09 Keras 2.2.4 is not compatible with Tensorflow 1.14 due to multi-gpu
Date: Tue, 10 Dec 2019 03:39:50 +0000
Message-ID: <72799.c563702816@nixpkgs.nixlore.dev>
In-Reply-To: <72799@nixpkgs.nixlore.dev>
References: <72799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72799#issuecomment-563702816
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done a full test. And 2.3.1 is what works.

I suggest backporting Keras 2.3.1 to 19.09.

TF 1.14 needs to be matched with Keras 2.3.1.

Although in the future Keras will be dropped, and focus will be on TF's embedded Keras API.
