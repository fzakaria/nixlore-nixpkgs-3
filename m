From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nixos] ttrss service does not start
Date: Tue, 16 Jul 2019 01:10:54 +0000
Message-ID: <64312.c511624992@nixpkgs.nixlore.dev>
In-Reply-To: <64312@nixpkgs.nixlore.dev>
References: <64312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64312#issuecomment-511624992
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer This is the best I can find: https://github.com/projectdelphai/ttrss-on-heroku/issues/6
It looks like running `ttrss_schema_pgsql.sql` manually against the database did the trick. Do you want to try that when you get a chance and report back?
