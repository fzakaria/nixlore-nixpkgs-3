From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-smi only reporting 3/4 GPUs while Ubuntu reports 4/4 GPUs
Date: Thu, 21 Nov 2019 00:41:25 +0000
Message-ID: <73804.c556659310@nixpkgs.nixlore.dev>
In-Reply-To: <73804@nixpkgs.nixlore.dev>
References: <73804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73804#issuecomment-556659310
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, this is what Ubuntu reports:

![ubuntu](https://user-images.githubusercontent.com/640797/69290327-bcf1bf00-0c53-11ea-818e-764edf6650e1.jpg)

This is what NixOS shows:

![nixosnvidiasmi](https://user-images.githubusercontent.com/640797/69290395-f0cce480-0c53-11ea-8a79-ee7666f9d108.png)

Notice that even the performance setting is different. Also the power usage. NixOS is setting the GPUs on P0 setting and running the temperature higher.
