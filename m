From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.9.1 -> 1.10
Date: Wed, 23 May 2018 15:23:51 +0000
Message-ID: <38445.c391388649@nixpkgs.nixlore.dev>
In-Reply-To: <38445@nixpkgs.nixlore.dev>
References: <38445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38445#issuecomment-391388649
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@azazel75 What @srhb says... and... This doesn't mean that you have to keep your server on unstable. Just port the changes into a custom module + overlay in your configuration until 18.09 becomes stable.
