From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mono44: Init at 4.4.1.0
Date: Fri, 24 Jun 2016 04:08:50 +0000
Message-ID: <16462.c228253859@nixpkgs.nixlore.dev>
In-Reply-To: <16462@nixpkgs.nixlore.dev>
References: <16462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16462#issuecomment-228253859
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be multiple issues, with a renaming of API libraries from `<number>` to `<number>-api` and also, warnings changed to default to errors. Would it be OK to leave `mono-4.0` as default, and add `mono-4.4` as a new entry?
