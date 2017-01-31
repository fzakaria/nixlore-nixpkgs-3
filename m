From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disable tcp_wrappers where possible
Date: Tue, 31 Jan 2017 12:44:35 +0000
Message-ID: <22312.c276353807@nixpkgs.nixlore.dev>
In-Reply-To: <22312@nixpkgs.nixlore.dev>
References: <22312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22312#issuecomment-276353807
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From googling around, `tcp_wrappers` seems to do a somewhat better job at host-based acl than iptables and provides an additional layer to cover up holes in the fw.
