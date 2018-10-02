From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: Add contrib/tensor_forest to rpath
Date: Tue, 02 Oct 2018 06:38:23 +0000
Message-ID: <47114.c426165059@nixpkgs.nixlore.dev>
In-Reply-To: <47114@nixpkgs.nixlore.dev>
References: <47114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47114#issuecomment-426165059
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this change locally and it fixes the same problem I encountered. It would be nice if this patch could be merged, since Tensorflow is fairly useless without it (a lot of real-world projects use contrib).
