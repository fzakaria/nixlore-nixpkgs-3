From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vcvrack: init at 0.5.1
Date: Mon, 01 Jan 2018 22:27:06 +0000
Message-ID: <33132.c354681513@nixpkgs.nixlore.dev>
In-Reply-To: <33132@nixpkgs.nixlore.dev>
References: <33132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33132#issuecomment-354681513
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for not publishing this earlier as I totally forgot about it but here's my hackish attempt - I've packaged the dependencies as well (if it makes sense to add them) https://github.com/sorki/nixpkgs/commit/2508164a9fa4cda912f8260a916a355d27811e20

Regarding plugins I really like what you did. To make the built-in plugin-manager working too you need to pass `VERSION` to make, see https://github.com/sorki/nixpkgs/commit/5264512c61a75cbdfec4b0910a864076de545fe4#diff-0a96701bbd982f577aab66458a659b5eR59
