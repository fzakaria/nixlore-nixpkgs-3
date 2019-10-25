From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Difficulty using pip in a venv
Date: Fri, 25 Oct 2019 16:47:57 +0000
Message-ID: <71178.c546428168@nixpkgs.nixlore.dev>
In-Reply-To: <71178@nixpkgs.nixlore.dev>
References: <71178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71178#issuecomment-546428168
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for my personal venv use, i need to do:
```
export PYTHONPATH=$PWD/.venv/lib/${python.sitePackages}:$PYTHONPATH
```
so that the install packages appear on the PYTHONPATH
