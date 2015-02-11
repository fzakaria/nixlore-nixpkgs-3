From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeTextFile: support large files,
Date: Wed, 11 Feb 2015 17:54:35 +0000
Message-ID: <6303.c73929064@nixpkgs.nixlore.dev>
In-Reply-To: <6303@nixpkgs.nixlore.dev>
References: <6303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6303#issuecomment-73929064
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively would this work?
```
cat <<EOF > "$n"
$text
EOF
```
