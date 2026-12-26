From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] treewide: use meta.{cmake,pkg}ConfigModules where possible
Date: Sat, 26 Dec 2026 16:34:52 +0000
Message-ID: <607221.c8097920180@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221#issuecomment-8097920180
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607221 --package vtk.tests.cmake-config --package spfft.tests.pkg-config --package adios2.tests.cmake-config --package libimagequant.tests.pkg-config --package libghostty-vt.tests.pkg-config --package linphonePackages.belcard.tests.cmake-config --package libopus.tests.pkg-config --package catalyst.tests.cmake-config --package pagmo2.tests.cmake-config --package nanobench.tests.cmake-config --package linphonePackages.bctoolbox.tests.cmake-config --package xen.tests.pkg-config --package cgns.tests.cmake-config --package c-blosc2.tests.cmake-config --package opencl-clhpp.tests.pkg-config --package soqt.tests.pkg-config --package libxml2.tests.pkg-config --package jwt-cpp.tests.cmake-config --package dlib.tests.pkg-config --package nuspell.tests.cmake-config --package cudaPackages.rmm.tests.cmake-config --package libtheora.tests.pkg-config --package libwbxml.tests.cmake-config --package xgboost.tests.pkg-config --package lz4.tests.cmake-config --package lz4.tests.pkg-config --package mmg.tests.cmake-config --package spla.tests.cmake-config --package libvmaf.tests.pkg-config --package nuspell.tests.pkg-config --package gdcm.tests.cmake-config --package viskores.tests.pkg-config --package librealsense.tests.pkg-config --package plutovg.tests.cmake-config --package mpv-unwrapped.tests.pkg-config --package soqt.tests.cmake-config --package plutovg.tests.pkg-config --package liblzf.tests.cmake-config --package libweaver.tests.cmake-config --package libdjinterop.tests.cmake-config --package c-blosc2.tests.pkg-config --package libxml2.tests.cmake-config --package openblas.tests.cmake-config --package openimagedenoise.tests.cmake-config --package libdjinterop.tests.pkg-config --package hdf5.tests.pkg-config --package ale.tests.cmake-config --package linphonePackages.bctoolbox.tests.pkg-config --package linphonePackages.bc-ispell.tests.cmake-config --package opencl-clhpp.tests.cmake-config --package materialx.tests.cmake-config --package librealsense.tests.cmake-config --package xgboost.tests.cmake-config --package spla.tests.pkg-config --package paraview.tests.cmake-config --package nativefiledialog-extended.tests.cmake-config --package zfp.tests.cmake-config --package liblzf.tests.pkg-config --package plutosvg.tests.pkg-config --package parmmg.tests.cmake-config --package libghostty-vt.tests.cmake-config --package dlib.tests.cmake-config --package vtk-dicom.tests.cmake-config --package plutosvg.tests.cmake-config --package cudaPackages.cuvs.tests.cmake-config --package scotch.tests.cmake-config --package cgal.tests.cmake-config --package cudaPackages.raft.tests.cmake-config --package openblas.tests.pkg-config --package viskores.tests.cmake-config --package libwbxml.tests.pkg-config --package hypre.tests.cmake-config --package hdf5.tests.cmake-config --package spfft.tests.cmake-config --package kagen.tests.cmake-config`
Commit: `23c66bf890d964e896a861d22b16cfbadbecbc1b`

---
### `x86_64-linux`

  ✅ 72 tests built:

- ale.tests.cmake-config
- adios2.tests.cmake-config
- cgns.tests.cmake-config
- c-blosc2.tests.cmake-config
- c-blosc2.tests.pkg-config
- cgal.tests.cmake-config
- hdf5.tests.cmake-config
- hdf5.tests.pkg-config
- dlib.tests.cmake-config
- jwt-cpp.tests.cmake-config
- catalyst.tests.cmake-config
- libdjinterop.tests.cmake-config
- libdjinterop.tests.pkg-config
- dlib.tests.pkg-config
- libghostty-vt.tests.pkg-config
- libghostty-vt.tests.cmake-config
- libimagequant.tests.pkg-config
- liblzf.tests.cmake-config
- liblzf.tests.pkg-config
- libopus.tests.pkg-config
- hypre.tests.cmake-config
- libtheora.tests.pkg-config
- libvmaf.tests.pkg-config
- libwbxml.tests.cmake-config
- libwbxml.tests.pkg-config
- libweaver.tests.cmake-config
- libxml2.tests.cmake-config
- libxml2.tests.pkg-config
- linphonePackages.bc-ispell.tests.cmake-config
- linphonePackages.bctoolbox.tests.cmake-config
- linphonePackages.bctoolbox.tests.pkg-config
- linphonePackages.belcard.tests.cmake-config
- lz4.tests.cmake-config
- lz4.tests.pkg-config
- kagen.tests.cmake-config
- mmg.tests.cmake-config
- materialx.tests.cmake-config
- nanobench.tests.cmake-config
- librealsense.tests.cmake-config
- gdcm.tests.cmake-config
- mpv-unwrapped.tests.pkg-config
- openblas.tests.cmake-config
- openblas.tests.pkg-config
- librealsense.tests.pkg-config
- opencl-clhpp.tests.cmake-config
- opencl-clhpp.tests.pkg-config
- pagmo2.tests.cmake-config
- nativefiledialog-extended.tests.cmake-config
- openimagedenoise.tests.cmake-config
- plutosvg.tests.cmake-config
- plutosvg.tests.pkg-config
- plutovg.tests.cmake-config
- plutovg.tests.pkg-config
- scotch.tests.cmake-config
- soqt.tests.cmake-config
- soqt.tests.pkg-config
- spfft.tests.cmake-config
- spfft.tests.pkg-config
- spla.tests.cmake-config
- spla.tests.pkg-config
- viskores.tests.cmake-config
- viskores.tests.pkg-config
- vtk-dicom.tests.cmake-config
- vtk.tests.cmake-config
- parmmg.tests.cmake-config
- paraview.tests.cmake-config
- nuspell.tests.cmake-config
- xgboost.tests.pkg-config
- xgboost.tests.cmake-config
- zfp.tests.cmake-config
- nuspell.tests.pkg-config
- xen.tests.pkg-config
