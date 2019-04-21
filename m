From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: etcd not init etcd.pem with services.kubernetes.roles master
Date: Sun, 21 Apr 2019 19:11:06 +0000
Message-ID: <59364.c485275264@nixpkgs.nixlore.dev>
In-Reply-To: <59364@nixpkgs.nixlore.dev>
References: <59364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59364#issuecomment-485275264
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Icerius  After clearing the data directories and rebuilding with `masterAddress = "localhost";` I received an error about `etcd` again but it was transient and thus I believe it will be fixed when the I update the channel as @johanot  pointed out.
