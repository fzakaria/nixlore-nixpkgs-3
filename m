From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow: add flags for efficent math on CPU
Date: Sat, 04 Nov 2017 10:18:05 +0000
Message-ID: <30786.c341886066@nixpkgs.nixlore.dev>
In-Reply-To: <30786@nixpkgs.nixlore.dev>
References: <30786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30786#issuecomment-341886066
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 No, it wouldn't -- TensorFlow doesn't support dynamic code paths depending on runtime architecture.

Thanks!
