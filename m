From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Update openssh to 7.8p1, disable DSA host keys in client-side config
Date: Tue, 25 Sep 2018 09:07:11 +0000
Message-ID: <47312.c424264013@nixpkgs.nixlore.dev>
In-Reply-To: <47312@nixpkgs.nixlore.dev>
References: <47312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47312#issuecomment-424264013
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, the reason I put these two commits together: the DSA patch no longer cleanly applies with 7.8p1, and I decided I'd rather remove it instead of try to update it.
