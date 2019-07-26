From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix string misuse
Date: Fri, 26 Jul 2019 13:37:08 +0000
Message-ID: <65367.c515455208@nixpkgs.nixlore.dev>
In-Reply-To: <65367@nixpkgs.nixlore.dev>
References: <65367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65367#issuecomment-515455208
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Among others, `git` changed because it depends on `docbook_xml_dtd_412`, which had its indentation changed.
