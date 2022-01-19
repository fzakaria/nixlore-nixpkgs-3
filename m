From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: Make unexpected resolvconf integration separately opt-in
Date: Wed, 19 Jan 2022 00:54:23 +0000
Message-ID: <67598.c1015973026@nixpkgs.nixlore.dev>
In-Reply-To: <67598@nixpkgs.nixlore.dev>
References: <67598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67598#issuecomment-1015973026
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bb2020 the quoted line is not relevant to whether or not dnsmasq is being used as a DNS cache, only to whether or not it sources DNS servers from an upstream DHCP server (via resolvconf).

As for whether or not it is "what most users do": I have only anecdotal evidence, in that I have yet to see someone deliberately using resolv-conf supplied DNS servers in dnsmasq, and I have seen many people deliberately using explicitly-configured DNS servers in dnsmasq instead. Is your own assertion also based on anecdotal evidence, or do you have some sort of harder data backing it?
