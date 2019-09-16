From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update-python-libraries: use version key for latest release
Date: Mon, 16 Sep 2019 11:41:17 +0000
Message-ID: <68857.c531741791@nixpkgs.nixlore.dev>
In-Reply-To: <68857@nixpkgs.nixlore.dev>
References: <68857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68857#issuecomment-531741791
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it does not include prereleases
```shell
$ curl -s https://pypi.org/pypi/Django/json | jq .info.version
"2.2.5"
```
![image](https://user-images.githubusercontent.com/65531/64955075-e6096400-d84c-11e9-96a7-4cd340e82d46.png)
