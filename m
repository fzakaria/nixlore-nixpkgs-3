From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ycmd: build with python3
Date: Wed, 03 Jul 2019 07:48:36 +0000
Message-ID: <64219.c507981441@nixpkgs.nixlore.dev>
In-Reply-To: <64219@nixpkgs.nixlore.dev>
References: <64219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64219#issuecomment-507981441
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, it would seem that YouCompleteMe has changed the name of that variable to `ycm_python_interpreter_path`, so you'll want to check that the above substitution is actually working -- I think you'll need to change the variable name appropriately.
