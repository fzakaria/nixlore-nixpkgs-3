From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installer iso does not boot with AMD Ryzen 7 with Vega 10 integrated graphics
Date: Sun, 20 Jan 2019 19:32:55 +0000
Message-ID: <54378.c455895031@nixpkgs.nixlore.dev>
In-Reply-To: <54378@nixpkgs.nixlore.dev>
References: <54378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54378#issuecomment-455895031
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You will need at least kernel 4.17 to use Ryzen APUs.  You could try building a custom ISO image with a newer kernel (https://www.phoronix.com/scan.php?page=article&item=ryzen-2400g-may&num=1)
