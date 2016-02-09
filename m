From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem when creating a user in MariaDB
Date: Tue, 09 Feb 2016 19:11:22 +0000
Message-ID: <12882.c182011607@nixpkgs.nixlore.dev>
In-Reply-To: <12882@nixpkgs.nixlore.dev>
References: <12882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12882#issuecomment-182011607
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should :

```
mysql -u bar foo -p -e "show databases;"
```

not be?

```
mysql -u bar -p -e "show databases;"
```
