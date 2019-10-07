From: "vladmaraev" <vladmaraev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Mon, 07 Oct 2019 14:10:55 +0000
Message-ID: <65041.c539030760@nixpkgs.nixlore.dev>
In-Reply-To: <65041@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#issuecomment-539030760
X-GitHub-Login: vladmaraev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stites Yes, this is not a problem anymore. Now I having an issue with (supposedly) convolution in pytorch: I get Segmentation Fault. Now I am trying to rebuild it with `cudatoolkit_10` instead of version 9. I will provide you with detail in case if it will not work.
