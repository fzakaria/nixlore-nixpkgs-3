From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 19.09 Keras 2.2.4 is not compatible with Tensorflow 1.14 due to multi-gpu
Date: Tue, 05 Nov 2019 02:14:10 +0000
Message-ID: <72799.c549632550@nixpkgs.nixlore.dev>
In-Reply-To: <72799@nixpkgs.nixlore.dev>
References: <72799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72799#issuecomment-549632550
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested with Keras 2.3.1, and the error no longer occurs. I suggest backporting Keras 2.3.1 to 19.09.
