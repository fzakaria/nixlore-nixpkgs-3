From: "bmenaman" <bmenaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot boot live cd
Date: Sat, 23 Sep 2017 10:22:13 +0000
Message-ID: <6265.c331624972@nixpkgs.nixlore.dev>
In-Reply-To: <6265@nixpkgs.nixlore.dev>
References: <6265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6265#issuecomment-331624972
X-GitHub-Login: bmenaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

had this problem today with the latest minimal iso on a 2015 Macbook Pro with refiind installed. fixed it by re-running dd with ´bs=4M´.  Though I suppose itś possible that the first dd failed.  If bs=4M is required the manual doesn´t mention it
