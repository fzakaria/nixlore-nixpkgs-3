From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iptables: Issues with additional chains (iptables -N)
Date: Wed, 11 Jan 2017 22:19:09 +0000
Message-ID: <21737.c272013827@nixpkgs.nixlore.dev>
In-Reply-To: <21737@nixpkgs.nixlore.dev>
References: <21737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21737#issuecomment-272013827
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

commit e4051e105c2dc677e7a4650e0c8a9d4053b3b836
```
# The "FW_REFUSE" chain performs logging and
# rejecting/dropping of packets.
ip46tables -N FW_REFUSE
```

@jokogr Seems like `FW_REFUSE` was used some time ago but was removed in 3bc3dc3940ba7079ca76341ade31c6c6a7580a9f
