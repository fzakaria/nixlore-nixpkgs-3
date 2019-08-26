From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] pythonPackages.apache-airflow: init at 1.10.3
Date: Mon, 26 Aug 2019 17:53:54 +0000
Message-ID: <65026.c524960277@nixpkgs.nixlore.dev>
In-Reply-To: <65026@nixpkgs.nixlore.dev>
References: <65026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65026#issuecomment-524960277
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@costrouc if it's very unlikely that another package will ever need to import this (E.g. it's an application), then I would package it as just an application, and may move it out of python modules (to discourage trying to import it). But I would still wait for @FRidh to input, as he probably has better insights into the correct actions.
